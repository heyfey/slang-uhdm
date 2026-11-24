module sub(output logic [15:0] a);
   localparam int P = 6;
   function automatic int f(int x); return x + 1; endfunction
   assign a = shortint'(real'(3));
endmodule
module top(output logic [15:0] a);
   sub u(.*);
endmodule
