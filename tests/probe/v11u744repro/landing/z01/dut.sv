package pkg;
  parameter int unsigned Lim = 4;
  function automatic int width_of(string s); return s.len(); endfunction
  class item;
    string name;
    bit [7:0] lo;
    bit [7:0] hi;
    int count;
    function new(string n);
      name = {n, "_item"};
      count = 0;
    endfunction
    function string full(string prefix, string sep);
      string tmp;
      tmp = {prefix, sep, name};
      if ({prefix, sep} != "") tmp = {tmp, sep};
      while (width_of({tmp, name}) < Lim) tmp = {tmp, "."};
      return {tmp, name};
    endfunction
    function bit [15:0] word(bit [7:0] extra);
      bit [15:0] w;
      w = {hi, lo};
      {hi, lo} = {lo, extra};
      w = w ^ {2{extra}};
      w = (count > 0) ? {extra, lo} : {{4{1'b0}}, hi, extra[3:0]};
      case ({hi[0], lo[0]})
        2'b01: count = count + 1;
        default: count = 0;
      endcase
      for (int k = 0; k < 2; k++) w = {w[7:0], lo} + k;
      $display("%0d %s", {hi, lo}, {name, name});
      return w;
    endfunction
    static function int twice(int a, int b);
      return width_of({"a", "b"}) + int'({a[3:0], b[3:0]});
    endfunction
    task run(input bit [7:0] d);
      lo <= {d[3:0], d[7:4]};
      assert ({hi, lo} != 16'h0);
    endtask
  endclass
endpackage
module dut (input logic clk);
  import pkg::*;
  item it;
  initial begin
    it = new("x");
    void'(it.full("p", "/"));
  end
endmodule
