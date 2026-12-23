module sub #(parameter int N = 1) (output logic [N-1:0][3:0] y);
  function automatic bit [N-1:0][3:0] f(int n);
    bit [N-1:0][3:0] l;
    l = '0;
    return l;
  endfunction
  localparam bit [N-1:0][3:0] P = f(N);
  assign y = P;
endmodule
module dut(output logic [6:0][3:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [2*i+2:0][3:0] t;
    sub #(.N(2*i+3)) u(.y(t));
  end
  assign y = g[2].t;
endmodule
