parameter logic [1:0] UC = 2'b10;
package p1;
  parameter logic [3:0] X = {UC, 2'b01};
endpackage
module dut (output logic [3:0] o);
  assign o = p1::X;
endmodule
