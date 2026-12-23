interface tys; endinterface
module rt #(parameter int K = 1) (tys types, input logic r, output logic o);
  assign o = r;
endmodule
module dut (input logic r, output logic o);
  tys t();
  rt #(.K(2)) u (.types(t), .r(r), .o(o));
endmodule
