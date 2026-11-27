// while loop accumulating selects, then a part-select read
module dut (output logic [3:0] y);
  function automatic logic [3:0] f(logic [7:0] g);
    logic [7:0] d;
    int i;
    d = '0;
    i = 0;
    while (i < 8) begin
      d[i] = g[7-i];
      i = i + 1;
    end
    return d[5:2];
  endfunction
  assign y = f(8'b1100_1010);
endmodule
