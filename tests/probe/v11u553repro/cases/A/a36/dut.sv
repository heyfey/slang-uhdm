// whole copy then select of the copy
module dut (output logic [3:0] y);
  function automatic logic [3:0] f(logic [7:0] v);
    logic [7:0] a;
    logic [3:0] b;
    a[7:4] = v[3:0];
    a[3:0] = v[7:4];
    b = a[7:4];
    return b;
  endfunction
  assign y = f(8'h1E);
endmodule
