module mB_bs11 (output logic [7:0] o);
  parameter P = 3'b101;
  
  function automatic [P:0] f(input [P:0] x); return x; endfunction
  logic [7:0] q;
  assign q = 8'(f(1));
  assign o = 8'd0;
endmodule
