module dut (output logic [3:0] y);
  localparam logic [7:0] W = 4;
  function automatic logic [W-1:0] f(input logic [3:0] m);
    logic [W-1:0] r = '1;
    r = r & m;
    return r;
  endfunction
  assign y = f(4'h5);
endmodule
