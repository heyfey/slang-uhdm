interface ifc;
  time t;
endinterface
module top(output int a [3]);
  for (genvar g = 0; g < 3; g++) begin : gb
    ifc i();
    assign a[g] = $bits(i.t);
  end
endmodule
