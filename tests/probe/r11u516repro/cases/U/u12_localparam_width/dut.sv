module dut #(parameter int D = 8) (output logic [3:0] y);
  localparam int PW = $clog2(D) + 1;
  function automatic logic [PW-1:0] f(input logic [3:0] m);
    logic [PW-1:0] r;
    r = '0;
    r = r | m;
    return r;
  endfunction
  assign y = f(4'h5);
endmodule
