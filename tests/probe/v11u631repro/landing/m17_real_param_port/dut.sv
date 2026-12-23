module kid #(parameter real Q = 0.0) (output logic [7:0] o);
  assign o = Q ? 8'd1 : 8'd2;
endmodule
module dut (output logic [7:0] o, output logic [7:0] p);
  kid #(.Q(2.5)) u (.o(o));
  kid v (.o(p));
endmodule
