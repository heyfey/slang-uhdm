module top #(parameter T = "G") (output logic [31:0] q);
  if (T == "G") begin : g
    int k = 7;
    assign q = k;
  end
endmodule
