interface ifc;
  function automatic logic [3:0] f(input int v);
    return v + 1;
  endfunction
  localparam P = f(3);
  logic [3:0] y;
  assign y = 0;
endinterface
module dut(output int y);
  ifc i();
  assign y = 0;
endmodule
