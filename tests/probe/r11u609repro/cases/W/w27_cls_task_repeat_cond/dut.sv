package p;
  class c;
    int q;
    task t(int k);
      bit [7:0] val;
      repeat (2) begin
        val = 8'h3;
        val[k] = 1'b1;
        q = val;
        if (val != 0) q = 1;
      end
    endtask
  endclass
endpackage
module dut; import p::*; c o; endmodule
