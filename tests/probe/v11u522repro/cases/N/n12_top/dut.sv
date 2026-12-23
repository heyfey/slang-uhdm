module top(output logic [15:0] a);
   localparam int P = 6;
   function automatic int f(int x); return x + 1; endfunction
   assign a = int'(unsigned'(3));
endmodule
