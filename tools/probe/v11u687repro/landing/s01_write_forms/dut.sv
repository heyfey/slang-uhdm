module dut(input logic clk, input logic s, input logic j, input logic c, input logic [3:0] d,
           output logic [33:0] o0, o1, o2, o3, o4);
  typedef struct packed {logic v; logic [1:0][7:0] k;} e_t;
  e_t [1:0] w0, w1, w2, w3, w4;
  always_comb begin
    w0 = '0;
    w0[s].k[j][c*4 +: 4] = d;
    w0[s].k[j][7 -: 2] = d[1:0];
  end
  always_ff @(posedge clk) begin
    w1[s].k[j][3:0] <= d;
    w1[0].k[1][c*4 +: 4] <= d;
  end
  always_comb begin
    w2 = '0;
    for (int n = 0; n < 2; n++) begin
      w2[n].k[j][n*4 +: 4] = d;
      w2[n].k[n][3:0] |= d;
    end
  end
  function automatic e_t [1:0] fw(input logic [3:0] x);
    e_t [1:0] r;
    r = '0;
    r[x[0]].k[x[1]][x[2]*4 +: 4] = x;
    return r;
  endfunction
  task automatic tw(input logic [3:0] x);
    w3 = '0;
    w3[x[0]].k[x[1]][x[2]*4 +: 4] = x;
    w3[x[0]].k[x[1]][3:2] += x[1:0];
  endtask
  always_comb tw(d);
  assign w4 = fw(d);
  assign o0 = w0; assign o1 = w1; assign o2 = w2; assign o3 = w3; assign o4 = w4;
endmodule
module top(input logic clk, input logic s, j, c, input logic [3:0] d, output logic [33:0] a0, a1, a2, a3, a4, b0, b1, b2, b3, b4);
  dut u0(clk, s, j, c, d, a0, a1, a2, a3, a4);
  dut u1(clk, j, s, c, ~d, b0, b1, b2, b3, b4);
endmodule
