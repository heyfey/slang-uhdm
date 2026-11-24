interface ifc;
  typedef logic [3:0] a_t;
  typedef a_t [1:0] b_t;
  typedef b_t c_t;
  c_t x;
endinterface
module dut(input logic [7:0] a, output logic [7:0] y);
  ifc i();
  assign i.x = a;
  assign y = i.x;
endmodule
