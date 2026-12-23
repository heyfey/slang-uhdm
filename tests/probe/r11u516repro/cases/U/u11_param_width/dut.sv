module dut #(parameter int W = 8) (output logic [7:0] y);
  function automatic logic [W-1:0] f(input logic [7:0] m);
    logic [W-1:0] r;
    r = '0;
    r = r | m;
    return r;
  endfunction
  assign y = f(8'h5);
endmodule
