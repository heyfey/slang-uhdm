module dut (output logic [3:0] y);
  localparam int PW = 4;
  function automatic logic [PW-1:0] f(input logic [3:0] m);
    logic [PW-1:0] r;
    r = '1;
    r = r & m;
    return r;
  endfunction
  assign y = f(4'h5);
endmodule
