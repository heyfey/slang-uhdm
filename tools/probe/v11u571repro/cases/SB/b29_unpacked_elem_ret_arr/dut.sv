module dut(input logic [2:0] a, input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [2:0] off);
    logic [7:0] arr [8];
    arr[3] = 8'd4;
    arr[off] = 8'd1;
    return arr[3];
  endfunction
  assign y = f(a);
endmodule
