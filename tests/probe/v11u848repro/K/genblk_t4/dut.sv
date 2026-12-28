// v848 grid K (kinds x texts parseName still threw on): kind genblk, escaped name \a#(=)
module top(input logic i, output logic o);
  if (1) begin : \a#(=) 
    logic w;
    assign w = i;
  end
  assign o = \a#(=) .w;
endmodule
