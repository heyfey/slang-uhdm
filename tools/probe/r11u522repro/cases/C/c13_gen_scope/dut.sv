module top(output logic o, output int p);
   if (1) begin : g
      assign o = logic'(1);
      assign p = int'(3);
   end
endmodule
