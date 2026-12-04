module dut(input logic [2:0] a, input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] v);
    logic [7:0] arr [2];
    arr[1] = 8'd4;
    arr[0] = v;
    return arr[1];
  endfunction
  assign y = f(s);
endmodule
