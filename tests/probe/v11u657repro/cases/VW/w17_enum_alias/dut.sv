package wp;
  typedef enum logic [1:0] { K0, K1, K2 } kind_t;
  typedef kind_t kal_t;
endpackage
module dut (input logic [1:0] d, output logic [1:0] q);
  wp::kal_t v;
  assign v = wp::kal_t'(d);
  assign q = v;
endmodule
