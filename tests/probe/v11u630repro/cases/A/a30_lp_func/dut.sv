module dut (output logic [127:0] w);
  function automatic [7:0] f(input [7:0] x); return x + 1; endfunction
  localparam [7:0] A = f(3);
  assign w = {A, 1'b0};
endmodule
