class C;
  function int f();
    logic signed [7:0] m [2];
    m[0] = 1;
    return m[0];
  endfunction
endclass
module t(input logic [7:0] a, output logic [7:0] y);
  assign y = a;
endmodule
