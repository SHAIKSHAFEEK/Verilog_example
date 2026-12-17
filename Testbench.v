module count_4bit_tb;
reg clk;
reg rst;
wire [3:0] count;
count_4bit uut ( 
.clk(clk), 
.rst(rst), 
.count(count) 
);
initial
  begin
     clk = 0; 
     forever#5clk =~clk; 
  end
initial 
  begin 
    rst = 1;
    #10; 
    rst =0; 
    #200; 
    $stop; 
  end
endmodule 
