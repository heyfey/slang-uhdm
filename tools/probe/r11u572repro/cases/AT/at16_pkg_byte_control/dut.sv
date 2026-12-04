// control: a package parameter has no elaborated copy of its own
package p;
  parameter byte P = 2'b11;
endpackage
module dut (output logic o);
  assign o = p::P[0];
endmodule
