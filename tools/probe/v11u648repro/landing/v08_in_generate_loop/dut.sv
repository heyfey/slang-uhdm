package p;
  typedef logic [1:0] t;
  typedef enum logic [1:0] {A, B} e;
  typedef struct packed {logic [1:0] f;} s;
endpackage
module dut #(parameter int N = 4) (
  input logic [7:0] a,
  output logic [7:0] b);
  for (genvar i = 0; i < 1; i++) begin : g
    p::t [N-1:0] v;
    assign v = a;
    assign b = v;
  end
endmodule
