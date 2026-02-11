Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase, System.Windows.Forms, System.Drawing, WindowsFormsIntegration

[System.Windows.Forms.Application]::EnableVisualStyles()

[xml]$xaml = @"
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="Shutdown Timer" Height="340" Width="380"
        WindowStartupLocation="CenterScreen" ResizeMode="CanMinimize"
        Background="#1e1e2e" Foreground="#cdd6f4" ShowInTaskbar="True">
    <Window.Resources>
        <Style x:Key="BtnPreset" TargetType="Button">
            <Setter Property="Background" Value="#313244"/>
            <Setter Property="Foreground" Value="#cdd6f4"/>
            <Setter Property="FontSize" Value="15"/>
            <Setter Property="FontWeight" Value="SemiBold"/>
            <Setter Property="BorderThickness" Value="0"/>
            <Setter Property="Padding" Value="0,10"/>
            <Setter Property="Cursor" Value="Hand"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="Button">
                        <Border x:Name="bd" Background="{TemplateBinding Background}" CornerRadius="8" Padding="{TemplateBinding Padding}">
                            <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
                        </Border>
                        <ControlTemplate.Triggers>
                            <Trigger Property="IsMouseOver" Value="True">
                                <Setter TargetName="bd" Property="Background" Value="#45475a"/>
                            </Trigger>
                            <Trigger Property="IsPressed" Value="True">
                                <Setter TargetName="bd" Property="Background" Value="#585b70"/>
                            </Trigger>
                        </ControlTemplate.Triggers>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>
        <Style x:Key="BtnCancel" TargetType="Button">
            <Setter Property="Background" Value="#f38ba8"/>
            <Setter Property="Foreground" Value="#1e1e2e"/>
            <Setter Property="FontSize" Value="14"/>
            <Setter Property="FontWeight" Value="Bold"/>
            <Setter Property="BorderThickness" Value="0"/>
            <Setter Property="Padding" Value="0,10"/>
            <Setter Property="Cursor" Value="Hand"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="Button">
                        <Border x:Name="bd" Background="{TemplateBinding Background}" CornerRadius="8" Padding="{TemplateBinding Padding}">
                            <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
                        </Border>
                        <ControlTemplate.Triggers>
                            <Trigger Property="IsMouseOver" Value="True">
                                <Setter TargetName="bd" Property="Background" Value="#eba0b3"/>
                            </Trigger>
                        </ControlTemplate.Triggers>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>
    </Window.Resources>

    <Grid Margin="24,20,24,20">
        <Grid.RowDefinitions>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="20"/>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="20"/>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="16"/>
            <RowDefinition Height="Auto"/>
        </Grid.RowDefinitions>

        <TextBlock Grid.Row="0" Text="Extinction programmee" FontSize="20" FontWeight="Bold"
                   Foreground="#cdd6f4" HorizontalAlignment="Center"/>

        <UniformGrid Grid.Row="2" Columns="4" HorizontalAlignment="Stretch">
            <Button x:Name="btn30" Content="30 min" Style="{StaticResource BtnPreset}" Margin="0,0,6,0"/>
            <Button x:Name="btn60" Content="1h" Style="{StaticResource BtnPreset}" Margin="3,0,3,0"/>
            <Button x:Name="btn120" Content="2h" Style="{StaticResource BtnPreset}" Margin="3,0,3,0"/>
            <Button x:Name="btn180" Content="3h" Style="{StaticResource BtnPreset}" Margin="6,0,0,0"/>
        </UniformGrid>

        <Grid Grid.Row="4">
            <Grid.ColumnDefinitions>
                <ColumnDefinition Width="*"/>
                <ColumnDefinition Width="Auto"/>
                <ColumnDefinition Width="Auto"/>
            </Grid.ColumnDefinitions>
            <TextBox x:Name="txtMin" Grid.Column="0" Background="#313244" Foreground="#cdd6f4"
                     FontSize="16" BorderThickness="0" Padding="12,8" VerticalContentAlignment="Center"
                     Text="45">
                <TextBox.Resources>
                    <Style TargetType="Border"><Setter Property="CornerRadius" Value="8,0,0,8"/></Style>
                </TextBox.Resources>
            </TextBox>
            <TextBlock Grid.Column="1" Text="min" Foreground="#a6adc8" FontSize="14"
                       VerticalAlignment="Center" Margin="8,0,12,0"/>
            <Button x:Name="btnGo" Grid.Column="2" Content="GO" Width="60"
                    Background="#a6e3a1" Foreground="#1e1e2e" FontSize="14" FontWeight="Bold"
                    BorderThickness="0" Padding="0,8" Cursor="Hand">
                <Button.Template>
                    <ControlTemplate TargetType="Button">
                        <Border x:Name="bd" Background="{TemplateBinding Background}" CornerRadius="0,8,8,0" Padding="{TemplateBinding Padding}">
                            <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
                        </Border>
                        <ControlTemplate.Triggers>
                            <Trigger Property="IsMouseOver" Value="True">
                                <Setter TargetName="bd" Property="Background" Value="#b8ecb0"/>
                            </Trigger>
                        </ControlTemplate.Triggers>
                    </ControlTemplate>
                </Button.Template>
            </Button>
        </Grid>

        <StackPanel Grid.Row="6" HorizontalAlignment="Center">
            <TextBlock x:Name="lblStatus" Text="Pret" FontSize="15" Foreground="#a6adc8"
                       HorizontalAlignment="Center"/>
            <TextBlock x:Name="lblCountdown" Text="" FontSize="28" FontWeight="Bold"
                       Foreground="#f9e2af" HorizontalAlignment="Center" Margin="0,4,0,8"/>
            <Button x:Name="btnCancel" Content="Annuler" Style="{StaticResource BtnCancel}"
                    Visibility="Collapsed" Width="160"/>
        </StackPanel>
    </Grid>
</Window>
"@

$reader = New-Object System.Xml.XmlNodeReader $xaml
$window = [Windows.Markup.XamlReader]::Load($reader)

$btn30       = $window.FindName("btn30")
$btn60       = $window.FindName("btn60")
$btn120      = $window.FindName("btn120")
$btn180      = $window.FindName("btn180")
$txtMin      = $window.FindName("txtMin")
$btnGo       = $window.FindName("btnGo")
$lblStatus   = $window.FindName("lblStatus")
$lblCountdown= $window.FindName("lblCountdown")
$btnCancel   = $window.FindName("btnCancel")

# --- Tray Icon with proper WinForms host ---
$script:trayIcon = New-Object System.Windows.Forms.NotifyIcon
$script:trayIcon.Text = "Shutdown Timer"
$script:trayIcon.Icon = [System.Drawing.Icon]::ExtractAssociatedIcon([System.Diagnostics.Process]::GetCurrentProcess().MainModule.FileName)
$script:trayIcon.Visible = $false

# Tray context menu (WinForms ContextMenu - more reliable than ContextMenuStrip for NotifyIcon)
$trayMenu = New-Object System.Windows.Forms.ContextMenu
$menuShow = $trayMenu.MenuItems.Add("Ouvrir")
$trayMenu.MenuItems.Add("-")
$menuQuit = $trayMenu.MenuItems.Add("Fermer")
$script:trayIcon.ContextMenu = $trayMenu

# State
$script:targetTime = $null
$script:timer = $null
$script:flashTimer = $null
$script:reallyClose = $false

function Show-Window {
    $window.Show()
    $window.ShowInTaskbar = $true
    $window.WindowState = 'Normal'
    $window.Activate()
}

# Tray: double click = open
$script:trayIcon.Add_DoubleClick({
    Show-Window
})

$menuShow.Add_Click({ Show-Window })

$menuQuit.Add_Click({
    shutdown /a 2>$null
    if ($script:timer) { $script:timer.Stop() }
    $script:trayIcon.Visible = $false
    $script:trayIcon.Dispose()
    $script:reallyClose = $true
    $script:app.Shutdown()
})

function Send-ToTray {
    $script:trayIcon.Visible = $true
    $window.ShowInTaskbar = $false
    $window.Hide()
    if ($script:targetTime) {
        $script:trayIcon.ShowBalloonTip(3000, "Shutdown Timer", "Timer actif - extinction a $($script:targetTime.ToString('HH:mm'))", [System.Windows.Forms.ToolTipIcon]::Info)
    } else {
        $script:trayIcon.ShowBalloonTip(3000, "Shutdown Timer", "En arriere-plan", [System.Windows.Forms.ToolTipIcon]::Info)
    }
}

# Close (X) → dialog
$window.Add_Closing({
    if ($script:reallyClose) { return }
    $_.Cancel = $true

    $dlg = New-Object System.Windows.Window
    $dlg.Title = "Shutdown Timer"
    $dlg.Height = 150
    $dlg.Width = 340
    $dlg.WindowStartupLocation = 'CenterOwner'
    $dlg.ResizeMode = 'NoResize'
    $dlg.WindowStyle = 'ToolWindow'
    $dlg.Background = [System.Windows.Media.BrushConverter]::new().ConvertFrom("#1e1e2e")
    $dlg.Owner = $window

    $stack = New-Object System.Windows.Controls.StackPanel
    $stack.Margin = [System.Windows.Thickness]::new(20,16,20,16)
    $stack.HorizontalAlignment = 'Center'

    $label = New-Object System.Windows.Controls.TextBlock
    $label.Text = "Fermer ou garder en arriere-plan ?"
    $label.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFrom("#cdd6f4")
    $label.FontSize = 14
    $label.HorizontalAlignment = 'Center'
    $label.Margin = [System.Windows.Thickness]::new(0,0,0,16)
    $stack.Children.Add($label) | Out-Null

    $btnPanel = New-Object System.Windows.Controls.StackPanel
    $btnPanel.Orientation = 'Horizontal'
    $btnPanel.HorizontalAlignment = 'Center'

    $btnFermer = New-Object System.Windows.Controls.Button
    $btnFermer.Content = "Fermer"
    $btnFermer.Width = 130
    $btnFermer.Height = 36
    $btnFermer.FontSize = 13
    $btnFermer.FontWeight = 'Bold'
    $btnFermer.Background = [System.Windows.Media.BrushConverter]::new().ConvertFrom("#f38ba8")
    $btnFermer.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFrom("#1e1e2e")
    $btnFermer.BorderThickness = [System.Windows.Thickness]::new(0)
    $btnFermer.Cursor = [System.Windows.Input.Cursors]::Hand
    $btnFermer.Margin = [System.Windows.Thickness]::new(0,0,12,0)
    $btnPanel.Children.Add($btnFermer) | Out-Null

    $btnBg = New-Object System.Windows.Controls.Button
    $btnBg.Content = "Arriere-plan"
    $btnBg.Width = 130
    $btnBg.Height = 36
    $btnBg.FontSize = 13
    $btnBg.FontWeight = 'Bold'
    $btnBg.Background = [System.Windows.Media.BrushConverter]::new().ConvertFrom("#a6e3a1")
    $btnBg.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFrom("#1e1e2e")
    $btnBg.BorderThickness = [System.Windows.Thickness]::new(0)
    $btnBg.Cursor = [System.Windows.Input.Cursors]::Hand
    $btnPanel.Children.Add($btnBg) | Out-Null

    $stack.Children.Add($btnPanel) | Out-Null
    $dlg.Content = $stack

    $script:closeChoice = $null
    $btnFermer.Add_Click({ $script:closeChoice = "close"; $dlg.Close() })
    $btnBg.Add_Click({ $script:closeChoice = "background"; $dlg.Close() })
    $dlg.ShowDialog() | Out-Null

    switch ($script:closeChoice) {
        'close' {
            shutdown /a 2>$null
            if ($script:timer) { $script:timer.Stop() }
            $script:trayIcon.Visible = $false
            $script:trayIcon.Dispose()
            $script:reallyClose = $true
            $script:app.Shutdown()
        }
        'background' {
            Send-ToTray
        }
    }
})

$window.Add_Closed({
    if ($script:reallyClose) {
        $script:trayIcon.Visible = $false
        $script:trayIcon.Dispose()
    }
})

function Start-ShutdownTimer([int]$minutes) {
    if ($minutes -lt 1) { return }
    # Cancel any existing shutdown first
    shutdown /a 2>$null
    $seconds = $minutes * 60
    shutdown /s /t $seconds /c "Extinction programmee dans $minutes min"
    $script:targetTime = (Get-Date).AddMinutes($minutes)
    $btnCancel.Visibility = "Visible"
    $script:trayIcon.Text = "Extinction a " + $script:targetTime.ToString("HH:mm")

    # Flash feedback
    $greenBrush = [System.Windows.Media.BrushConverter]::new().ConvertFrom("#a6e3a1")
    $normalBrush = [System.Windows.Media.BrushConverter]::new().ConvertFrom("#a6adc8")
    $lblStatus.Foreground = $greenBrush
    $lblStatus.Text = "Timer lance !"

    if ($script:flashTimer) { $script:flashTimer.Stop() }
    $script:flashTimer = New-Object System.Windows.Threading.DispatcherTimer
    $script:flashTimer.Interval = [TimeSpan]::FromMilliseconds(800)
    $script:flashTimer.Add_Tick({
        $lblStatus.Foreground = $normalBrush
        $lblStatus.Text = "Extinction a " + $script:targetTime.ToString("HH:mm")
        $script:flashTimer.Stop()
    })
    $script:flashTimer.Start()

    if ($script:timer) { $script:timer.Stop() }
    $script:timer = New-Object System.Windows.Threading.DispatcherTimer
    $script:timer.Interval = [TimeSpan]::FromSeconds(1)
    $script:timer.Add_Tick({
        $remaining = $script:targetTime - (Get-Date)
        if ($remaining.TotalSeconds -le 0) {
            $lblCountdown.Text = "00:00:00"
            $script:timer.Stop()
        } else {
            $lblCountdown.Text = $remaining.ToString("hh\:mm\:ss")
            $script:trayIcon.Text = "Extinction dans " + $remaining.ToString("hh\:mm\:ss")
        }
    })
    $script:timer.Start()
}

function Stop-ShutdownTimer {
    shutdown /a 2>$null
    if ($script:timer) { $script:timer.Stop() }
    $script:targetTime = $null
    $lblStatus.Text = "Annule"
    $lblCountdown.Text = ""
    $btnCancel.Visibility = "Collapsed"
    $script:trayIcon.Text = "Shutdown Timer"
}

$btn30.Add_Click({ Start-ShutdownTimer 30 })
$btn60.Add_Click({ Start-ShutdownTimer 60 })
$btn120.Add_Click({ Start-ShutdownTimer 120 })
$btn180.Add_Click({ Start-ShutdownTimer 180 })
$btnGo.Add_Click({
    $val = 0
    if ([int]::TryParse($txtMin.Text, [ref]$val)) { Start-ShutdownTimer $val }
})
$txtMin.Add_KeyDown({
    if ($_.Key -eq 'Return') {
        $val = 0
        if ([int]::TryParse($txtMin.Text, [ref]$val)) { Start-ShutdownTimer $val }
    }
})
$btnCancel.Add_Click({ Stop-ShutdownTimer })

# Use Application.Run instead of ShowDialog for proper WinForms tray icon support
$script:app = New-Object System.Windows.Application
$script:app.ShutdownMode = 'OnExplicitShutdown'
$script:app.Run($window) | Out-Null
