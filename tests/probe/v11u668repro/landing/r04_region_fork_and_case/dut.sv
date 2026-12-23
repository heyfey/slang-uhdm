module top(input logic [1:0] s, output logic y, output logic z);
  generate
    always @* case (s)
      2'd0: y = 1'b0;
      default: y = 1'b1;
    endcase
    initial fork
      z = 1'b0;
    join
  endgenerate
endmodule
