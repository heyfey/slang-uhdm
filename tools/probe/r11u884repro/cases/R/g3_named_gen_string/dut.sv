module top (output logic y);
  generate
    begin : DSM
      string SOME_STRING;
    end
  endgenerate
  initial $display("%s", DSM.SOME_STRING);
  assign y = 1'b0;
endmodule
