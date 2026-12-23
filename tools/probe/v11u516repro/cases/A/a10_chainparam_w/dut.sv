module dut(input logic [7:0] a, output logic [7:0] y);
  localparam W = 12;
  localparam W2 = W;
  function automatic logic [7:0] f(input logic [7:0] m);
    logic [W2-1:0] r = '1;
    r = r & m;
    return r[7:0];
  endfunction
  assign y = f(8'h5);
endmodule
