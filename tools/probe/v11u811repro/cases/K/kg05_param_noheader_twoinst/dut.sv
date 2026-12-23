module sub(output logic [7:0] o);
  parameter logic [7:0] X = 8'h5A;
  localparam logic [7:0] T [3] = '{default: X};
  assign o = T[0];
endmodule
module dut(output logic [7:0] o1, output logic [7:0] o2);
  sub #(.X(8'h11)) u1(.o(o1));
  sub u2(.o(o2));
endmodule
