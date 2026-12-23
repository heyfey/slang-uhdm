class reg_seq;
  int unsigned hits;
  task bash(int k);
    bit [63:0] val;
    val = 64'h0;
    if (k < 64) begin
      val[k] = 1'b1;
      if (val != 64'h0) hits = hits + 1;
      $display("%0d", val);
    end
  endtask
endclass
module dut;
  reg_seq s;
  initial begin
    s = new;
    s.bash(3);
  end
endmodule
