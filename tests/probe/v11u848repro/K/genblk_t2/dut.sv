// v848 grid K (kinds x texts parseName still threw on): kind genblk, escaped name \\
module top(input logic i, output logic o);
  if (1) begin : \\ 
    logic w;
    assign w = i;
  end
  assign o = \\ .w;
endmodule
