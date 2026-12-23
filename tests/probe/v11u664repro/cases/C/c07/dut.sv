module child(output logic [3:0] o = 'h5);
endmodule
module dut #(parameter E = 1) (output logic [3:0] w);
  if (E) begin : gi
    child u(.o(w));
  end
endmodule
