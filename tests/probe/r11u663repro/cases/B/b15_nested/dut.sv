module child #(parameter bit [3:0] R = 4'b1011) (output logic [3:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    for (genvar j = 0; j < 2; j++) begin : h
      assign o[2*i+j] = R[2*i+j];
    end
  end
endmodule
module dut(output logic [3:0] o);
  child u (.o(o));
endmodule
