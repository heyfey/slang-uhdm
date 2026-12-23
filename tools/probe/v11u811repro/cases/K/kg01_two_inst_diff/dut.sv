module sub #(parameter logic [7:0] X = 8'h5A) (output logic [7:0] o);
  localparam logic [7:0] T [3] = '{0: X, default: 8'h1};
  assign o = T[0];
endmodule
module dut(output logic [7:0] o1, output logic [7:0] o2);
  sub #(.X(8'h11)) u1(.o(o1));
  sub #(.X(8'h22)) u2(.o(o2));
endmodule
