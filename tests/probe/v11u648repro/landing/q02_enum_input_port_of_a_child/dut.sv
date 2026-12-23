package p;
  typedef logic [1:0] t;
  typedef enum logic [1:0] {A, B} e;
  typedef struct packed {logic [1:0] f;} s;
endpackage
module ch #(parameter int N = 4) (
  input p::e [N-1:0] i,
  output logic [7:0] o);
  assign o = i;
endmodule
module dut (input logic [7:0] a, output logic [7:0] b);
  ch u (.i(a), .o(b));
endmodule
