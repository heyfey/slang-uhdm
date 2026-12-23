module dut(input logic clk, input logic [3:0] i, output logic [3:0] o0, o1, o2, o3, o4, o5);
  typedef struct packed {logic a; logic b;} e_t;
  function automatic logic [3:0] fa(logic [3:0] x);
    e_t [1:0] v;
    v = x;
    return v;
  endfunction
  function logic [3:0] fs(logic [3:0] x);
    e_t [1:0] v;
    v = ~x;
    fs = v;
  endfunction
  function automatic e_t [1:0] fr(logic [3:0] x);
    return x;
  endfunction
  task automatic tk(input logic [3:0] x, output logic [3:0] y);
    e_t [1:0] v;
    v = x;
    y = v;
  endtask
  always_comb begin
    e_t [1:0] v;
    v = i;
    o0 = v;
  end
  always_ff @(posedge clk) begin : named
    e_t [1:0] v;
    v = i;
    o1 <= v;
  end
  always_comb begin
    o2 = '0;
    for (int k = 0; k < 2; k++) begin
      e_t [1:0] w;
      w = i;
      o2 = o2 ^ w;
    end
  end
  always_comb begin
    begin : inner
      e_t [1:0] v;
      e_t [1:0] u;
      v = i;
      u = v;
      o3 = u;
    end
  end
  always_comb tk(i, o4);
  assign o5 = fa(i) ^ fs(i) ^ fr(i);
endmodule
module top(input logic clk, input logic [3:0] i, output logic [3:0] a0, a1, a2, a3, a4, a5, b0, b1, b2, b3, b4, b5);
  dut u0(clk, i, a0, a1, a2, a3, a4, a5);
  dut u1(clk, ~i, b0, b1, b2, b3, b4, b5);
endmodule
