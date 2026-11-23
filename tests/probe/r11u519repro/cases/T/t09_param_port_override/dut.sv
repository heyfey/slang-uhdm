module c #(parameter int N = 1) (input logic [7:0] a, output logic [7:0] y);
  function automatic int f(input int x);
    return x * 2;
  endfunction
  localparam int P = f(N);
  assign y = P + a;
endmodule
module dut(input logic [7:0] a, output logic [7:0] y);
  c #(.N(5)) u (.a(a), .y(y));
endmodule
