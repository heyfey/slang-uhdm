module child #(parameter W = 4'h4) (output logic [W-1:0] o);
  assign o = '0;
endmodule
module top;
  logic [5:0] o;
  child #(.W(6)) u(o);
endmodule
