module dut(input logic [2:0] a, input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [2:0] off);
    logic [7:0] arr [8];
    logic [7:0] r;
    arr[off] = 8'd1;
    r = 8'd6;
    return r;
  endfunction
  assign y = f(a);
endmodule
