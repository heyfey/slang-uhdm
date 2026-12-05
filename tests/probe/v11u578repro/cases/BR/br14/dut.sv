module dut (input logic [2:0] x, output logic [1:0] y);
  localparam [7:0] p = 8'h5;
  function automatic logic [1:0] f(input logic [2:0] k);
    return p[k +: 2];
  endfunction
  assign y = f(x);
endmodule
