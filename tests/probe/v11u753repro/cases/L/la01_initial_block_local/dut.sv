module top;
  int r;
  initial begin
    int a[string][$];
    a["k"].push_back(1);
    r = a["k"].size();
  end
endmodule
