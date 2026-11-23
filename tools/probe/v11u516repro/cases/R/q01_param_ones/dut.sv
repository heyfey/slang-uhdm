module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] m);
    return '1;
  endfunction
  localparam P = f(8'h1);
  assign y = P;
endmodule
