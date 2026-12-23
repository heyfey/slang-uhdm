package p;
  typedef enum logic [1:0] {A, B} e;
  typedef logic [1:0] t;
endpackage
module dut #(parameter int N = 4) (
  input logic [9:0] b, output logic [9:0] o);
  if (1) begin : g
    p::e [N+1:0] a;
    assign a = b;
    assign o = a;
  end
endmodule
