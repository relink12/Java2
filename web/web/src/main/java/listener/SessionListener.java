package listener;

import jakarta.servlet.annotation.WebListener;
import jakarta.servlet.http.HttpSessionEvent;
import jakarta.servlet.http.HttpSessionListener;
import java.util.concurrent.atomic.AtomicInteger;

@WebListener
public class SessionListener implements HttpSessionListener {

    private final AtomicInteger activeSessions = new AtomicInteger();

    @Override
    public void sessionCreated(HttpSessionEvent se) {
        activeSessions.incrementAndGet();
        System.out.println("Session创建: " + se.getSession().getId());
        System.out.println("当前活跃会话数: " + activeSessions.get());

        // 设置session超时时间30分钟
        se.getSession().setMaxInactiveInterval(30 * 60);
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        activeSessions.decrementAndGet();
        String username = (String) se.getSession().getAttribute("username");
        System.out.println("Session销毁: " + se.getSession().getId() + ", 用户: " + username);
        System.out.println("当前活跃会话数: " + activeSessions.get());
    }

    public int getActiveSessionsCount() {
        return activeSessions.get();
    }
}