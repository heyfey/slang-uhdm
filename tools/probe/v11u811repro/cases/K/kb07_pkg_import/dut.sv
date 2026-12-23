package p;
  localparam logic [7:0] X = 8'h5A;
endpackage
module dut(output logic [7:0] o);
  import p::*;
  localparam logic [7:0] T [3] = '{default: X};
  assign o = T[1];
endmodule
