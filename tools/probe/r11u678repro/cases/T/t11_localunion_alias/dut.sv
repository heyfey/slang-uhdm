module dut (input logic [7:0] a, output logic [7:0] y);
  typedef union packed {
    logic [7:0] x;
    logic [7:0] z;
  } un_t;
  typedef un_t a_t;
  a_t c;
  assign c = a;
  assign y = c;
endmodule
