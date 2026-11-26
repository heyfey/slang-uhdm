module dut (input logic [3:0] a, output logic [3:0] o);
  function automatic [3:0] f1(input [3:0] p); f1 = ~p; endfunction
  function automatic [3:0] f2(input [3:0] q); f2 = q + 4'd1; endfunction
  assign o = f2(f1(a));
endmodule
