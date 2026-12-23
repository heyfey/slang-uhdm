class C;
  localparam logic [7:0] X = 8'h5A;
  localparam logic [7:0] T [3] = '{default: X};
endclass
module dut(output logic [7:0] o);
  assign o = C::T[1];
endmodule
