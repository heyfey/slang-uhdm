module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] m);
    logic [7:0] r = '1;
    r = r & m;
    return r;
  endfunction
  localparam P = f(8'h5);
  assign y = P;
endmodule
