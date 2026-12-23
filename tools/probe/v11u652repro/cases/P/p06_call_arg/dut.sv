module wrap (output logic [7:0] w);
  localparam int A = 5;
  function automatic logic [7:0] f(input logic [3:0] x); return x; endfunction
  assign w = f(A[3:0]) + 1;
endmodule
module dut (output logic [7:0] w);
  wrap u (.w(w));
endmodule
