module sub #(parameter logic [7:0] X = 8'h5A) (output logic [7:0] o);
  localparam logic [7:0] T [3] = '{default: X};
  assign o = T[0];
endmodule
module mid(output logic [7:0] o);
  sub #(.X(8'h33)) s(.o(o));
endmodule
module dut(output logic [7:0] o1, output logic [7:0] o2);
  mid m1(.o(o1));
  mid m2(.o(o2));
endmodule
