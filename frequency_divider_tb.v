module tb();
  reg clk,rst;
  wire clk_out;
  
  frequency_divider dut(.clk(clk), .rst(rst), .clk_out(clk_out));
  
  initial begin
    clk = 1'b0;
    #1 rst = 1'b1;
    #10 rst = 1'b0;
  end 
  always #5 clk = ~clk;
  
  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0,tb);
  end 
  
  initial #300 $finish;

endmodule 
