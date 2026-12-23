module child #(parameter logic [3:0][1:0] A = {8'hA5},
               parameter logic [3:0][1:0] B = A,
               parameter logic [3:0][1:0] C = B) (output logic o);
  assign o = 1'b0;
endmodule
module top (output logic o);
  child #(.B(8'h11)) u (.o(o));
endmodule
