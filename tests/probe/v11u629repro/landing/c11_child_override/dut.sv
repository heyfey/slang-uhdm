module kid #(parameter int K = 77) (output logic [7:0] o);
  assign o = 8'(K) - 8'd1;
endmodule
module dut (output logic [7:0] o);
  kid #(.K(300)) u (.o(o));
endmodule
