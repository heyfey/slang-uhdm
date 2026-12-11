parameter k = 3;
typedef logic [k:0] pk_t;
module test(input logic [3:0] a);
  wire pk_t w;
  assign w = a;
endmodule
